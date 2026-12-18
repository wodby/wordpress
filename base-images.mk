# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:de7de24915b3a42fc07dd5393ed2b3ca8893acfc2fe581f75b0f1061e8c3fc5b
BASE_IMAGE_DIGEST_8.2-r26 := sha256:e7dffc78c87ae9aeee802802aa422ca53c16289c7200ab3e98fb9023b7dc068f
BASE_IMAGE_DIGEST_8.3 := sha256:4078ae468491f8cffc5bf64810f0ebfdc505762db59e28c95d85442f70511ba6
BASE_IMAGE_DIGEST_8.3-r26 := sha256:4418bd7ab795a5d2cb01174947502376aec449bbd94eb9e5bd42084782e23fe3
BASE_IMAGE_DIGEST_8.4 := sha256:089863848a9a9192f7a1a785848b9f7deeb382278addb7597b46b05d478d9f70
BASE_IMAGE_DIGEST_8.4-r26 := sha256:cfe96216e52a2fd37d741bcd958732e85fe5fd794bd745b9aa20cbb7853f05f5
BASE_IMAGE_DIGEST_8.5 := sha256:0191fda02863c7e9e3fc0b608ad9b10f0fab207c55e02f8b3bbc44f93c0d5e38
BASE_IMAGE_DIGEST_8.5-r26 := sha256:57a4dde84c993dcc126feb4e8f8c9d9b17eca6f97c17eed083a981f5afc6b9f1

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
