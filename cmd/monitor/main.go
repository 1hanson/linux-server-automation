package main

import (
	"errors"
"os/exec"
	"fmt"
	"os"
	"path/filepath"

	"github.com/1hanson/linux-server-automation/internal/monitor"
)

const version = "1.0.0"

func main() {
	fmt.Println("======================================")
	fmt.Println("       LINUX SERVER MONITOR")
	fmt.Println("======================================")

	if len(os.Args) < 2 || os.Args[1] == "help" {
		showHelp()
		return
	}

	command := os.Args[1]

	if command == "version" {
		fmt.Println("Linux Server Monitor v" + version)
		return
	}

	executable, err := os.Executable()
	if err != nil {
		fmt.Fprintln(os.Stderr, "ERROR: Could not locate executable:", err)
		os.Exit(1)
	}

	projectDir := filepath.Dir(executable)

	err = monitor.RunScript(projectDir, command)

	if err != nil {
		var exitErr *exec.ExitError

		if errors.As(err, &exitErr) {
			fmt.Fprintf(
				os.Stderr,
				"ERROR: Monitoring script failed with exit code %d\n",
				exitErr.ExitCode(),
			)
			os.Exit(exitErr.ExitCode())
		}

		fmt.Fprintln(os.Stderr, "ERROR:", err)
		os.Exit(1)
	}
}

func showHelp() {
	fmt.Println()
	fmt.Println("Usage:")
	fmt.Println("  linux-monitor <command>")

	fmt.Println()
	fmt.Println("Available Commands:")
	fmt.Println("  system       Display system information")
	fmt.Println("  cpu          Monitor CPU usage")
	fmt.Println("  memory       Monitor memory usage")
	fmt.Println("  disk         Monitor disk usage")
	fmt.Println("  processes    Monitor running processes")
	fmt.Println("  logs         Analyze system logs")
	fmt.Println("  health       Assess server health")
	fmt.Println("  all          Run all monitoring components")
	fmt.Println("  help         Display this help message")
	fmt.Println("  version      Display application version")
	fmt.Println()
}
