Date: Sat, 26 Feb 2011 15:39:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [FFADO-devel] [PATCH libraw1394] fix start_on_cycle on
	firewire-core
Message-ID: <20110226153949.6abbf1bf@stein>
In-Reply-To: <1298729772.9297.4.camel@euan-bigamd>
References: <201102261002.p1QA2PCD007443@mercury.physics.adelaide.edu.au>
	<1298729772.9297.4.camel@euan-bigamd>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Euan de Kock <euan@dekock.net>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

On Feb 26 Euan de Kock wrote:
> I would like to get a copy of the libraw1394 that has these recent
> patches, is there an accessible repository out there. Or even a Tar ball
> that's up to date.
> 
> I have a copy of
> git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git but this is
> only current to November 2010.

This is current.  To try the new patches, you can for example do this:

$ git checkout -b mine master
(Creates and switches to a new branch called mine which is identical with
master.)

Save the two e-mails
	"[PATCH libraw1394] fix start_on_cycle on firewire-core"
	by Clemens, Thu, 24 Feb 2011 17:34:10 +0100
	http://article.gmane.org/gmane.linux.kernel.firewire.devel/14805/raw
and
	"Re: [FFADO-user] DICE and FFADO with Juju"
	by Clemens on Fri, 25 Feb 2011 08:48:22 +0100
	http://article.gmane.org/gmane.linux.kernel.firewire.devel/14811/raw
somewhere.

$ git am ~/email1 ~/email2
(Applies and commits each patch.)
$ make
$ sudo make install
-- 
Stefan Richter
-=====-==-== --=- ==-=-
http://arcgraph.de/sr/



