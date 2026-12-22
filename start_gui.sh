#!/bin/bash
pkill -f websockify 2>/dev/null
pkill -f Xtigervnc 2>/dev/null
pkill -f xfwm4 2>/dev/null
rm -f /tmp/.X1-lock /tmp/.X11-unix/X1

Xtigervnc :1 -geometry 1280x800 -depth 24 -rfbport 5901 -localhost -SecurityTypes None &
sleep 1
websockify --web=/usr/share/novnc/ 6080 localhost:5901 &

mkdir -p /tmp/xfce_home/.config /tmp/xfce_home/.cache
USER_LINE="designer:x:$(id -u):$(id -g):designer:/tmp/xfce_home:/bin/bash"

if [ -w /etc/passwd ]; then
  grep -q ":$(id -u):" /etc/passwd || echo "$USER_LINE" >> /etc/passwd
  DISPLAY=:1 HOME=/tmp/xfce_home dbus-run-session -- xfwm4 --compositor=off &
else
  NSS_LIB=$(find /usr/lib /lib -name "libnss_wrapper.so*" 2>/dev/null | head -n 1)
  if [ -n "$NSS_LIB" ]; then
    echo "$USER_LINE" > /tmp/passwd
    echo "designer:x:$(id -g):" > /tmp/group
    LD_PRELOAD="$NSS_LIB" NSS_WRAPPER_PASSWD=/tmp/passwd NSS_WRAPPER_GROUP=/tmp/group \
      DISPLAY=:1 HOME=/tmp/xfce_home dbus-run-session -- xfwm4 --compositor=off &
  fi
fi

echo "Listo. Abrí el puerto 6080 en Ports -> vnc.html -> Connect."
