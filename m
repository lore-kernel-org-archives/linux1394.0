Subject: in_bus_reset watchdog
Message-ID: <OF35E0DA7B.35A15DF9-ONC1256CDD.007BCEF3@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 14:41:01 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

As I still suffer from getting stuck in a in_bus_reset state, I=B4d
like to write a small "watchdog" app that monitors ieee1394 and
reboots if I get stuck in in_bus_reset.

How can I check this from userspace? Is the only way to do this
to parse /proc/bus/ieee1394/devices?

Regards
      Mathias





