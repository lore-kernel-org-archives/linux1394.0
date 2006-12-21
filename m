Message-ID: <458ABB35.2080102@s5r6.in-berlin.de>
Date: Thu, 21 Dec 2006 17:49:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] New firewire stack - updated patches
References: <20061220005822.GB11746@devserv.devel.redhat.com>	
	<458913AC.7080300@s5r6.in-berlin.de> <45897478.6070308@redhat.com>	
	<45898785.4000209@s5r6.in-berlin.de> <458997B5.3040607@redhat.com>	
	<4589B09E.40503@s5r6.in-berlin.de>
	<59ad55d30612201505g3e177131k693b73a657647c02@mail.gmail.com>
In-Reply-To: <59ad55d30612201505g3e177131k693b73a657647c02@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

(cutting off lkml)

Kristian H=F8gsberg wrote:
> I was going to go for the same compromise wrt mixed networks, that is,
> don't do gap count optimization at all.  If you want performance from
> your 1394b disks, don't use them with 1394a nodes.

I agree, even though mixed environments are not exactly uncommon among
1394b users. Also, there are some buggy PHYs out there which cause
seriously degraded throughput in BOSS arbitration mode. They work much
better if forced into 1394a gap based arbitration. But I don't see a way
to let the drivers detect such a PHY bug and do something about it.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D-=3D-=3D
http://arcgraph.de/sr/



