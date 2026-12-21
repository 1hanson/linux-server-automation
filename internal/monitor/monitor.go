package monitor

import (
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
)

// Scripts maps CLI commands to their corresponding Bash scripts.
var Scripts = map[string]string{
	"system":    "scripts/system-info.sh",
	"cpu":       "scripts/cpu-monitor.sh",
	"memory":    "scripts/memory-monitor.sh",
	"disk":      "scripts/disk-monitor.sh",
	"processes": "scripts/process-monitor.sh",
	"logs":      "scripts/log-monitor.sh",
	"health":    "scripts/health-check.sh",
	"all":       "scripts/monitor.sh",
}

// GetScript returns the script associated with a command.
func GetScript(command string) (string, bool) {
	script, exists := Scripts[command]
	return script, exists
}

// ResolveScript returns the absolute path to a monitoring script.
func ResolveScript(projectDir string, command string) (string, bool) {
	script, exists := GetScript(command)

	if !exists {
		return "", false
	}

	return filepath.Join(projectDir, script), true
}

// RunScript executes a monitoring script.
func RunScript(projectDir string, command string) error {
	scriptPath, exists := ResolveScript(projectDir, command)

	if !exists {
		return fmt.Errorf("unknown monitoring command: %s", command)
	}

	if _, err := os.Stat(scriptPath); err != nil {
		return fmt.Errorf("could not locate script: %s", scriptPath)
	}

	cmd := exec.Command("bash", scriptPath)
	cmd.Dir = projectDir
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr

	return cmd.Run()
}
