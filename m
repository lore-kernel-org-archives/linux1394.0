From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: state of arm_[gs]et_buf() and iso recv mode patches ?
Message-ID: <20030915094305.GA18045@localhost>
References: <15398.1063606302@www29.gmx.net>
Mime-Version: 1.0
Content-Type: text/plain-8bit
Content-Disposition: inline
In-Reply-To: <15398.1063606302@www29.gmx.net>
Content-Transfer-Encoding: quoted-printable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 15 02:44:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from a.neundorf-work@gmx.net (a.neundorf-work@gmx.net):

> How is the work with the two iso receive modes going ? (OHCI=20
> packet-per-buffer vs. BUFFER_FILL).  I think there was a mail that ther=
e is
> no=20
> equivalent for lynx cards. Nevertheless I would like to see this featur=
e go
> in,=20
> since my app depends on it.=20

I wonder also if the BUFFER_FILL mode is going to work with user provided=
 buffers?=20
This would be a realy usefull feature especially for digital cameras.=20

I think that it does not make sense to leave this feature out because PCI=
LYNX won=B4t=20
support it, as long as the presence of this feature can be queried by the=
 application.=20

 -Arne






