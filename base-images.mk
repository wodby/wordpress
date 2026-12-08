# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:74fa6318474397ace1eee482902b0768b7435a2a5e3812b52a1c214123d54253
BASE_IMAGE_DIGEST_8.2-r23 := sha256:d98c39b1d74ca72fa989090ee93fd2427df4f0f5b973a4e9c5d3674bcaef322b
BASE_IMAGE_DIGEST_8.3 := sha256:8ebc5ba685886c1d0a8f1afae8d7d08ff3bd9f0f435957c10fa9dce434f9040e
BASE_IMAGE_DIGEST_8.3-r23 := sha256:c2da4d57fed91831336a13ef36e58fb6a100c6f150afb09558c9bf9d844daee5
BASE_IMAGE_DIGEST_8.4 := sha256:cd1acce961f1cd9430b6b2070e491be8b3c409045003fabfb72108c4103226a7
BASE_IMAGE_DIGEST_8.4-r23 := sha256:ee169df66654f3bed470811ba518744a83a5ac001f2a5c2b133308695a15c2f2
BASE_IMAGE_DIGEST_8.5 := sha256:6efc1d02a279302f23f42b1186e2534fb8d17b2c6003a64cad47a64ec19ab1a0
BASE_IMAGE_DIGEST_8.5-r23 := sha256:9df3c53d776c565ab46e09fac38884e8bb1b3b1dc931b99fbadc4f6df695578e

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
