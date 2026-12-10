# https://avd.aquasec.com/misconfig/kubernetes/general/avd-ksv-0125/
package ksv0125

import rego.v1

trusted_registries := {
	"dhi.io",
	"ghcr.io",
	"gcr.io",
	"docker.io",
	"git.nentwich.dev",
}
