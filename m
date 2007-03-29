Message-ID: <460B6861.1060102@s5r6.in-berlin.de>
Date: Thu, 29 Mar 2007 09:18:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>		<45F11BD7.5010406@jenoptik.com>		<59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>		<46092476.3020305@jenoptik.com>	<46094186.4010306@s5r6.in-berlin.de>		<59ad55d30703271139u3d442790l3c99ffc7b6ba07c6@mail.gmail.com>		<460A0A79.8050901@jenoptik.com>	<59ad55d30703281130ga33425dyd89c14ec6f4e09ec@mail.gmail.com>
	<460B6146.5040202@jenoptik.com>
In-Reply-To: <460B6146.5040202@jenoptik.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Steineck <christian.steineck@jenoptik.com>
Cc: linux1394-devel@lists.sourceforge.net

Christian Steineck wrote:
[git clone http://people.freedesktop.org/~krh/libraw1394.gi]
> error: cannot unpack ff50fb74f342cbd1df47fabc61e2a88d8af82ecb from 
> /home/christian/src/git/libraw1394/.git/objects/pack/pack-a3a76ba28944e8bf14615247a58f2d75dfc6a5e7.pack
> <this one comes a big couple of times>
> 
> error: Unable to find 43ff08083e24e0a12e664d863acea68f23a76ed6 under 
> http://people.freedesktop.org/~krh/libraw1394.git/
> Cannot obtain needed blob 43ff08083e24e0a12e664d863acea68f23a76ed6
> while processing commit 5659d28c2de4a3b7ca1b9a77d847478303475996

Here and now, git clone via http:// ends in this error:
Getting pack list for http://people.freedesktop.org/~krh/libraw1394.git/
error: Unable to find 0000000000000000000000000000000000000000 under
http://people.freedesktop.org/~krh/libraw1394.git/

(But git clone via the git:// protocol works for me. It's git version
1.4.4.4 here.)
-- 
Stefan Richter
-=====-=-=== --== ===-=
http://arcgraph.de/sr/



