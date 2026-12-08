# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:74fa6318474397ace1eee482902b0768b7435a2a5e3812b52a1c214123d54253
BASE_IMAGE_DIGEST_8.2-r24 := sha256:d132a46f9da4c95d3a7cbc5bc53527bc3f3cea514b49b82edfc47fa669ad61d8
BASE_IMAGE_DIGEST_8.3 := sha256:8ebc5ba685886c1d0a8f1afae8d7d08ff3bd9f0f435957c10fa9dce434f9040e
BASE_IMAGE_DIGEST_8.3-r24 := sha256:ba785df58b869cbcbcd59aac6af65edde87e9bf72f4d754c3ddf688265b9d51d
BASE_IMAGE_DIGEST_8.4 := sha256:cd1acce961f1cd9430b6b2070e491be8b3c409045003fabfb72108c4103226a7
BASE_IMAGE_DIGEST_8.4-r24 := sha256:96c0961f631c93ecf08e0ff9b09a793c7a1e09f646526000d925c3520404c12e
BASE_IMAGE_DIGEST_8.5 := sha256:6efc1d02a279302f23f42b1186e2534fb8d17b2c6003a64cad47a64ec19ab1a0
BASE_IMAGE_DIGEST_8.5-r24 := sha256:6c64ae321a01b92975b0cccabdaa426a0c1395ca27141b7a80fc7251c049dea3

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
