# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:24701747ff1fdb398effc8b29dcf76e5404d030c5806035cc602fdbe7d13be94
BASE_IMAGE_DIGEST_8.2-r23 := sha256:d98c39b1d74ca72fa989090ee93fd2427df4f0f5b973a4e9c5d3674bcaef322b
BASE_IMAGE_DIGEST_8.3 := sha256:86749f5fe3c6d0f712d6ea50f3c6b228880b89ebcd545d2ab837a017f06ed495
BASE_IMAGE_DIGEST_8.3-r23 := sha256:c2da4d57fed91831336a13ef36e58fb6a100c6f150afb09558c9bf9d844daee5
BASE_IMAGE_DIGEST_8.4 := sha256:983107b394f4e24528b78e46744b848dbb5e479cd0ddec8cf99bfe475521b781
BASE_IMAGE_DIGEST_8.4-r23 := sha256:ee169df66654f3bed470811ba518744a83a5ac001f2a5c2b133308695a15c2f2
BASE_IMAGE_DIGEST_8.5 := sha256:faee1fd314677d8d00d12f467f1310c78b76c434aa638c5e729fbd404bdc4608
BASE_IMAGE_DIGEST_8.5-r23 := sha256:9df3c53d776c565ab46e09fac38884e8bb1b3b1dc931b99fbadc4f6df695578e

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
