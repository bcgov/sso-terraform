resource "keycloak_openid_client" "p2p_gateway_client" {
  count = var.p2p_pzgw_jwks_url ? 1 : 0

  realm_id = module.realm.id

  client_id   = "p2p-rg-pzgw"
  name        = "P2P Kong Gateway for Token Exchange"
  description = "Service account used by Kong to exchange requesting client token with target client's token for resource access"

  service_accounts_enabled        = true
  client_authenticator_type       = "client-jwt"
  standard_token_exchange_enabled = true
  extra_config = {
    "jwks.url" : var.p2p_pzgw_jwks_url
    "use.jwks.url" : "true"
  }
}


resource "keycloak_openid_client" "p2p_css_client" {
  count = var.p2p_css_jwks_url ? 1 : 0

  source = "../../oidc-client"

  realm_id = module.realm.id

  client_id   = "p2p-css-tkn-exch-svc-acct"
  name        = "P2P CSS Authentication Client"
  description = "Service account used by P2P to authenticate to CSS"

  service_accounts_enabled  = true
  client_authenticator_type = "client-secret"
  extra_config = {
    "jwks.url" : var.p2p_css_jwks_url
    "use.jwks.url" : "true"
  }
}
