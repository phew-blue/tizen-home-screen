ns := "dev"
tools := "deploy/tizen-home-screen-tools"

# Build, sign and install the home screen onto the Family Room TV
tv-install ref="dev":
    kubectl -n {{ns}} exec {{tools}} -c app -- tv-install {{ref}} app

# Install Mediarr, signed here, from the Mediarr server it belongs to (prod or dev)
tv-mediarr server="prod":
    kubectl -n {{ns}} exec {{tools}} -c app -- tv-install {{server}} mediarr

# Install the probe app (spike) onto the TV
tv-probe ref="dev":
    kubectl -n {{ns}} exec {{tools}} -c app -- tv-install {{ref}} probe

# Show the last probe report from the preview server
tv-probe-report:
    curl -fsS https://tizen-home-screen.dev.phew.blue/probe | jq .
