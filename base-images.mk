# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:1ca81050c0e3fa6e727d1f6d67d8322ff44f4a2c213c547438d3521a6ed56d32
BASE_IMAGE_DIGEST_8.2-r23 := sha256:d98c39b1d74ca72fa989090ee93fd2427df4f0f5b973a4e9c5d3674bcaef322b
BASE_IMAGE_DIGEST_8.3 := sha256:02715e99cd5ba54475add21ed101346b5cc97452c9b3fc930bd883e016f0ea8b
BASE_IMAGE_DIGEST_8.3-r23 := sha256:c2da4d57fed91831336a13ef36e58fb6a100c6f150afb09558c9bf9d844daee5
BASE_IMAGE_DIGEST_8.4 := sha256:ce23e94e6c0342b1c1e8cb5d6511cd9759f9ee14b62a07d3786fd560e43b5f73
BASE_IMAGE_DIGEST_8.4-r23 := sha256:ee169df66654f3bed470811ba518744a83a5ac001f2a5c2b133308695a15c2f2
BASE_IMAGE_DIGEST_8.5 := sha256:2096f1520c7a1e985b4d5cdf51b2005e563ba45b7b05562c836dd34daad85b9b
BASE_IMAGE_DIGEST_8.5-r23 := sha256:9df3c53d776c565ab46e09fac38884e8bb1b3b1dc931b99fbadc4f6df695578e

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
