From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: libiec61883 update
Message-Id: <20041012084814.04b0dc4e.hvilleneuve@cvds.com>
In-Reply-To: <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
References: <1093658780.8987.11.camel@localhost.localdomain>
	<20040924085304.0841987e.hvilleneuve@cvds.com>
	<17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
	<20040929001232.2faaf045.hugo@hugovil.com>
	<20041006004025.50067944.hugo@hugovil.com>
	<1097128768.3676.8.camel@localhost.localdomain>
	<20041007084837.6a623d44.hugo@hugovil.com>
	<25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 12 05:55:32 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Fri, 8 Oct 2004 12:58:34 -0400 (EDT)
<dan@dennedy.org> wrote:
> > If the plug host needs to be a separate application, then how do we
> > proceed? For example, do my audio player (that wants to use libiec61883
> > to do the streaming) need to create a separate process to host the
> > plugs? If it is the case, I don't like that idea too much :)
>=20
> would it be acceptable for your app to fork/exec a plug host executable?

I think it is too complicated.

> It will take a fair amount of analysis to undercover what is going on
> here, but essentially, in a single process, a synchronous call is used to
> do a 1394-async read back to ourselves, which serves requests on callback
> within raw1394_loop_iterate(). So there is a natural contention,
> concurrency problem there. It might be resolvable by using
> raw1394_start_read() instead of raw1394_read() and establishing a tag
> handler to receive the response. Alternatively, in libiec61883/plug.c, we
> can just see if the read request is to ourselves, and just go directly
> instead of thru 1394. I think I prefer the latter.
Yes, it would be the best thing to do right now, just checking if the reque=
st is to ourselves and processing it directly.

	Hugo.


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



