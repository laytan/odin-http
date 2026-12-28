package client

import "core:testing"

@(test)
test_parse_endpoint_ip_default_port :: proc(t: ^testing.T) {
	_, ep, err := parse_endpoint("http://10.0.20.107/")
	testing.expect(t, err == nil)
	testing.expect_value(t, ep.port, 80)

	_, ep, err = parse_endpoint("https://10.0.20.107/")
	testing.expect(t, err == nil)
	testing.expect_value(t, ep.port, 443)
}

@(test)
test_parse_endpoint_ip_explicit_port :: proc(t: ^testing.T) {
	_, ep, err := parse_endpoint("http://10.0.20.107:8080/")
	testing.expect(t, err == nil)
	testing.expect_value(t, ep.port, 8080)
}
