From: YE Chengfeng <cyeaa@connect.ust.hk>
Subject: firewire: suspected uaf issue
Date: Fri, 5 Nov 2021 07:07:42 +0000
Message-ID: <TYCP286MB1188FABA20A0F8F3C6498E538A8E9@TYCP286MB1188.JPNP286.PROD.OUTLOOK.COM>
Content-Language: zh-CN
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "stefanr@s5r6.in-berlin.de" <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>

Hi,

We notice that after client_put(client); at #line 1316, client is dereferen=
ced l(e.g., #line 1318), and we don't see any client_get(client) like state=
ment before clientt_put(client). Could it be a uaf issue?

https://github.com/torvalds/linux/blob/master/drivers/firewire/core-cdev.c#=
L1316

Best regards.
Chengfeng



