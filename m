From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: Problems with VIDEO_IOC_LISTEN_CHANNEL under 2.6.5
Message-ID: <00cf01c44501$0aed3c60$78416b82@Quassia>
MIME-Version: 1.0
In-Reply-To: <1076513592.2420.7.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 28 15:14:11 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Linux1394-Devel' <linux1394-devel@lists.sourceforge.net>

Folks, I just tried the Debian 2.6.5 distribution.  With libdc1394 (under
Coriander), the VIDEO_IOC_LISTEN_CHANNEL balks with error 22 (EINVAL).  This
call works fine under 2.4 kernels.  Any idea what's going on?  I don't get
any helpful kern printouts in /var/log/messages like I did with the 2.4
kernels -- are these going somewhere else?

Cheers --Kurt




