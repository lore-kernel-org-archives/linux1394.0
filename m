From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: amdtp streaming problem
Message-Id: <20040427092740.3663f7c4.hvilleneuve@cvds.com>
In-Reply-To: <1083034358.1923.60.camel@kino.dennedy.org>
References: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
	<20040420092444.1eca543f.hvilleneuve@cvds.com>
	<1083034358.1923.60.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 27 06:29:08 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

On Mon, 26 Apr 2004 22:52:38 -0400
Dan Dennedy <dan@dennedy.org> wrote:

> I just caught the tail end of this, and in a hurry to catch up to the
> original problem. However, I suggest you get libiec61883 from
> linux1394.org Subversion repository for the new way to transmit amdtp.
> Feel free to add reception and submit a patch.

I'm currently using amdtp transmission (from the PC to the external Firewir=
e device), and this is with that part that the bug is occuring. I would lik=
e it to be fixed, rather than start with another way. I'm willing to try to=
 fix it myself, but I'm no expert at DMA or OHCI, and I'm not sure where to=
 start, so I need a little help.

Are people using video cameras to transmit having the same kind of problems=
 (transmission stops after a few seconds)?


--=20
------------------------------------
 Hugo Villeneuve
 Concepteur de produits, mat=E9riel /
 Product developer, hardware

 CVDS Inc.
 (514) 426-7879 ext.242
 hvilleneuve@cvds.com
 www.cvds.com
------------------------------------



