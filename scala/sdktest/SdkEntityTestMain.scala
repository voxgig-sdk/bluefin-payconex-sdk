// Aggregating entry point for the generated per-entity SDK tests. Drives
// every <Entity>EntityTest / <Entity>DirectTest object through one shared
// SdkTestReport and exits non-zero on any failure.
// Run: scala-cli run . --main-class SdkEntityTestMain

object SdkEntityTestMain {

  def main(args: Array[String]): Unit = {
    val rep = new SdkTestReport()

    AccountEntityTest.run(rep)
    AccountUpdaterScheduleWithResultEntityTest.run(rep)
    AccountUpdaterScheduleWithResultDirectTest.run(rep)
    AccountUpdaterSubscriptionWithResultEntityTest.run(rep)
    AccountUpdaterUpdateEntityTest.run(rep)
    AccountUpdaterUpdateDirectTest.run(rep)
    ApiKeyEntityTest.run(rep)
    ApiKeyDirectTest.run(rep)
    ApiKeyScopeEntityTest.run(rep)
    ApiKeyScopeDirectTest.run(rep)
    ApplePayMerchantDetailEntityTest.run(rep)
    ApplePayMerchantDetailDirectTest.run(rep)
    ApplePaySessionEntityTest.run(rep)
    DynamicDescriptorEntityTest.run(rep)
    DynamicDescriptorDirectTest.run(rep)
    IframeEntityTest.run(rep)
    IframeDirectTest.run(rep)
    IframeInstanceEntityTest.run(rep)
    IframeInstanceDirectTest.run(rep)
    N3DEntityTest.run(rep)
    N3DDirectTest.run(rep)
    RecordEntityTest.run(rep)
    SubscriptionEntityTest.run(rep)
    SubscriptionDirectTest.run(rep)
    ThreeDSecureBrowserAuthenticateEntityTest.run(rep)
    ThreeDSecureBrowserInitEntityTest.run(rep)
    TransactionDetailEntityTest.run(rep)
    TransactionDetailDirectTest.run(rep)
    TransactionMetaEntityTest.run(rep)
    WebhookEntityTest.run(rep)
    WebhookDirectTest.run(rep)

    ReadmeExamplesTest.run(rep)

    rep.finish("ENTITY")
  }
}
