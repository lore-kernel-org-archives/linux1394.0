Message-ID: <45F53E64.4020502@jenoptik.com>
Date: Mon, 12 Mar 2007 12:49:56 +0100
From: Christian Steineck <christian.steineck@jenoptik.com>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
In-Reply-To: <m3vehc6b2b.fsf@dinky.bitplanet.net>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Kristian,

maybe we have to keep in mind here that inotify support has also to be=20
provided through libc. I use libc-2.3.5 and can't use inotify because it=20
is not supported (so your libraw1394 emulation is not usable out of the=20
box here). I trie to build up a rootfs where i can build some things=20
against current libc-2.4 for testing purposes.

Greets

Christian

Kristian H=F8gsberg schrieb:
> Note that both epoll and inotify are available in recent kernels, and
> since we need the new stack to be available, depending on these
> features is not a problem.=20=20





