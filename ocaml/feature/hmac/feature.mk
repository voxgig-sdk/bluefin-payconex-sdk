# BluefinPayconex SDK: the hmac feature build.
#
# GENERATED because the model activates `hmac` for this target. Appended,
# as the secrets feature's build is, so the two compose.

FEATURE_INC += -I +unix -I feature -I feature/hmac
FEATURE_LIB := $(filter-out unix.cma,$(FEATURE_LIB)) unix.cma
FEATURE_SRC += feature/hmac/hmac_crypto.ml feature/hmac_feature.ml
FEATURE_TESTS += test/feature/hmac/t_hmac.ml
