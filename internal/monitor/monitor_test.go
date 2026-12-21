package monitor

import (
	"path/filepath"
	"testing"
)

func TestGetScript(t *testing.T) {

	tests := []struct {
		command      string
		expectedPath string
		shouldExist  bool
	}{
		{"cpu", "scripts/cpu-monitor.sh", true},
		{"memory", "scripts/memory-monitor.sh", true},
		{"disk", "scripts/disk-monitor.sh", true},
		{"system", "scripts/system-info.sh", true},
		{"processes", "scripts/process-monitor.sh", true},
		{"logs", "scripts/log-monitor.sh", true},
		{"health", "scripts/health-check.sh", true},
		{"all", "scripts/monitor.sh", true},
		{"unknown", "", false},
	}

	for _, test := range tests {

		t.Run(test.command, func(t *testing.T) {

			path, exists := GetScript(test.command)

			if exists != test.shouldExist {
				t.Errorf(
					"Expected existence %v, got %v",
					test.shouldExist,
					exists,
				)
			}

			if path != test.expectedPath {
				t.Errorf(
					"Expected path %q, got %q",
					test.expectedPath,
					path,
				)
			}
		})
	}
}
func TestResolveScript(t *testing.T) {

	projectDir := t.TempDir()

	tests := []struct {
		command     string
		expected    string
		shouldExist bool
	}{
		{
			command:     "cpu",
			expected:    filepath.Join(projectDir, "scripts/cpu-monitor.sh"),
			shouldExist: true,
		},
		{
			command:     "memory",
			expected:    filepath.Join(projectDir, "scripts/memory-monitor.sh"),
			shouldExist: true,
		},
		{
			command:     "health",
			expected:    filepath.Join(projectDir, "scripts/health-check.sh"),
			shouldExist: true,
		},
		{
			command:     "unknown",
			expected:    "",
			shouldExist: false,
		},
	}

	for _, test := range tests {

		t.Run(test.command, func(t *testing.T) {

			path, exists := ResolveScript(projectDir, test.command)

			if exists != test.shouldExist {
				t.Errorf(
					"Expected existence %v, got %v",
					test.shouldExist,
					exists,
				)
			}

			if path != test.expected {
				t.Errorf(
					"Expected path %q, got %q",
					test.expected,
					path,
				)
			}
		})
	}
}
