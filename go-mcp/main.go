package main

import (
	"context"
	"flag"
	"fmt"
	"log"
	"net/http"
	"os"

	"github.com/modelcontextprotocol/go-sdk/mcp"
	sdk "github.com/voxgig-sdk/bluefin-payconex-sdk/go"
)

func main() {
	transport := flag.String("transport", "stdio", "transport: stdio | http")
	addr := flag.String("addr", ":8080", "listen address for http transport")
	flag.Parse()

	// Configure from the environment, which a secrets vault can fill.
	// Unset -> nil config defaults.
	var opts map[string]any
	if apikey := os.Getenv("BLUEFIN_PAYCONEX_APIKEY"); apikey != "" {
		opts = map[string]any{"apikey": apikey}
	}
	if secret := os.Getenv("BLUEFIN_PAYCONEX_SECRET"); secret != "" {
		if opts == nil {
			opts = map[string]any{}
		}
		opts["secret"] = secret
	}
	if base := os.Getenv("BLUEFIN_PAYCONEX_BASE"); base != "" {
		if opts == nil {
			opts = map[string]any{}
		}
		opts["base"] = base
	}
	client, err := sdk.NewBluefinPayconexSDK(opts)
	if err != nil {
		log.Print(err)
		if line := unsetLine(err); "" != line {
			log.Print(line)
		}
		os.Exit(1)
	}
	server := mcp.NewServer(
		&mcp.Implementation{
			Name:    "bluefin-payconex",
			Version: "0.1.1",
		},
		nil,
	)
	registerTools(server, client)

	switch *transport {
	case "stdio":
		if err := server.Run(context.Background(), &mcp.StdioTransport{}); err != nil {
			log.Fatalf("stdio server: %v", err)
		}
	case "http":
		handler := mcp.NewStreamableHTTPHandler(
			func(r *http.Request) *mcp.Server { return server },
			nil,
		)
		log.Printf("MCP streamable HTTP server listening on %s", *addr)
		if err := http.ListenAndServe(*addr, handler); err != nil {
			log.Fatalf("http server: %v", err)
		}
	default:
		fmt.Fprintf(os.Stderr, "unknown transport %q (want stdio | http)\n", *transport)
		os.Exit(2)
	}
}
