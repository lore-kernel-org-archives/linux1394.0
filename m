From: Bernhard Kaindl <bk@suse.de>
Subject: Re: using a linux pc as an ieee1394 device
In-Reply-To: <20060508123726.A7650@mail.macqel.be>
Message-ID: <Pine.LNX.4.64.0605091602280.24915@jbgna.fhfr.qr>
References: <20060508123726.A7650@mail.macqel.be>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  9 08:06:02 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel@lists.sourceforge.net

On Mon, 8 May 2006, Philippe De Muyter wrote:
> 
> Hi all,
> 
> I would like to make a linux pc act as a ieee1394 dcam/iidc camera,
> to be able to replay recorded video sequences.  Does such a library or
> program already exist, and if not, are there reasons why it would be
> impossible ?

Dear Philippe,

I'm not a DC1394 expert, but as you are resending this now, you seem
to want an answer, so..:

I did not see a library ore application which does dcam/iidc playout,
but there are a other applications like dv1394 for playout of DV data

http://dv1394d.sourceforge.net/

or endpoint

http://oss.oracle.com/projects/endpoint/

to make a linux node appear as a SBP2-target, so it should certainly
be possible and there are already products on the market which send
digtial video out of a firewire port:

http://www.1394imaging.com/en/products/converters/dfg13941e/overview/
http://www.pixelink.com/products.asp?id=13

If you want to produce a video1394 playout server for raw, uncompressed
video, you may have to have someone working on it who is paid to do it
for you.

If sending DV(50)-compressed data instead is ok for you, you can
consider looking at normal DV playout software like dv1394d or
even dvgrab or simply cat the data out out the dv1394 devices.

The latest ffmpeg appearently can create DVPRO50 files which
provides more image fidelity than what the standard DV codec
provides using 25 Mbits of bandwith. There are also already
some video-to-DV converters which do exactly that on the market.

Bernhard

PS: Please don't cross-post, I only also have to crosspost
to answer your questions, but in general there are separate
mailing lists to use them separately.



