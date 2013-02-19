Date: Tue, 19 Feb 2013 10:09:07 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH linux-next v2] firewire: fw_device_init: 'minor' may be used
	uninitialized
Message-ID: <20130219100907.5dff3124@stein>
In-Reply-To: <1361222676-113069-1-git-send-email-tim.gardner@canonical.com>
References: <1361222343-112898-1-git-send-email-tim.gardner@canonical.com>
	<1361222676-113069-1-git-send-email-tim.gardner@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>, Tim Gardner <tim.gardner@canonical.com>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Date: Mon, 18 Feb 2013 14:24:36 -0700
From: Tim Gardner <tim.gardner@canonical.com>

'firewire: convert to idr_alloc()' accidentally orphaned 'minor'.

drivers/firewire/core-device.c: In function =E2=80=98fw_device_init=E2=80=
=99:
drivers/firewire/core-device.c:1029:24: warning: =E2=80=98minor=E2=80=99 ma=
y be used uninitialized in this function [-Wuninitialized]

Signed-off-by: Tim Gardner <tim.gardner@canonical.com>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Andrew, please send this on together with the other idr patches,
or even merge this into patch "firewire: convert to idr_alloc()" before
the latter reaches upstream.

 drivers/firewire/core-device.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
index b946330..03ce7d9 100644
--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -1017,10 +1017,11 @@ static void fw_device_init(struct work_struct *work)
=20
 	fw_device_get(device);
 	down_write(&fw_device_rwsem);
-	ret =3D idr_alloc(&fw_device_idr, device, 0, 1 << MINORBITS, GFP_KERNEL);
+	minor =3D idr_alloc(&fw_device_idr, device, 0, 1 << MINORBITS,
+			GFP_KERNEL);
 	up_write(&fw_device_rwsem);
=20
-	if (ret < 0)
+	if (minor < 0)
 		goto error;
=20
 	device->device.bus =3D &fw_bus_type;


--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D --=3D- =3D--=3D=3D
http://arcgraph.de/sr/



