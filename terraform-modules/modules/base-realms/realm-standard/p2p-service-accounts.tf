resource "keycloak_openid_client" "p2p_gateway_client" {
  count = var.p2p_pzgw_jwks_url != null && var.p2p_pzgw_jwks_url != "" ? 1 : 0

  realm_id = module.realm.id

  client_id   = "p2p-rg-pzgw"
  enabled     = true
  name        = "P2P Kong Gateway for Token Exchange"
  description = "Service account used by Kong to exchange requesting client token with target client's token for resource access"

  access_type                     = "CONFIDENTIAL"
  service_accounts_enabled        = true
  client_authenticator_type       = "client-jwt"
  standard_token_exchange_enabled = true
  extra_config = {
    "jwks.url" : var.p2p_pzgw_jwks_url
    "use.jwks.url" : "true"
  }
}

resource "keycloak_generic_protocol_mapper" "p2p_gateway_client_aud_mapper" {
  count = var.p2p_pzgw_jwks_url != null && var.p2p_pzgw_jwks_url != "" ? 1 : 0

  realm_id        = module.realm.id
  client_id       = keycloak_openid_client.p2p_gateway_client[count.index].id
  name            = "p2p_aud"
  protocol        = "openid-connect"
  protocol_mapper = "oidc-audience-mapper"
  config = {
    "included.client.audience" : keycloak_openid_client.p2p_gateway_client[count.index].client_id,
    "id.token.claim" : "false",
    "lightweight.claim" : "false",
    "access.token.claim" : "true",
    "introspection.token.claim" : "true",
    "userinfo.token.claim" : "false"
  }
}


resource "keycloak_openid_client" "p2p_css_client" {
  count = var.p2p_css_jwks_url != null && var.p2p_css_jwks_url != "" ? 1 : 0

  realm_id = module.realm.id

  client_id   = "p2p-css-tkn-exch-svc-acct"
  enabled     = true
  name        = "P2P CSS Authentication Client"
  description = "Service account used by P2P to authenticate to CSS"

  access_type               = "CONFIDENTIAL"
  service_accounts_enabled  = true
  client_authenticator_type = "client-secret"
  extra_config = {
    "jwks.url" : var.p2p_css_jwks_url
    "use.jwks.url" : "true"
  }
}

resource "keycloak_generic_protocol_mapper" "p2p_css_client_aud_mapper" {
  count = var.p2p_css_jwks_url != null && var.p2p_css_jwks_url != "" ? 1 : 0

  realm_id        = module.realm.id
  client_id       = keycloak_openid_client.p2p_css_client[count.index].id
  name            = "p2p_aud"
  protocol        = "openid-connect"
  protocol_mapper = "oidc-audience-mapper"
  config = {
    "included.client.audience" : keycloak_openid_client.p2p_css_client[count.index].client_id,
    "id.token.claim" : "false",
    "lightweight.claim" : "false",
    "access.token.claim" : "true",
    "introspection.token.claim" : "true",
    "userinfo.token.claim" : "false"
  }
}
