Subject: Re: 2.4.21-pre6 with Rev 893 hangs on load of ohci1394
References: <qwwfzoe13nf.fsf@decibel.fi.muni.cz>
	<20030419231348.GB2528@phunnypharm.org>
From: Petr Konecny <pekon@informatics.muni.cz>
In-Reply-To: <20030419231348.GB2528@phunnypharm.org>
Message-ID: <qwwbrz212eb.fsf@decibel.fi.muni.cz>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 19 16:42:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

>>>>> Ben Collins (Ben) said:

 Ben> What happens when you compile is MP? Could you try that please?
I suppose you meant UP. That does not hang.

 >> I was able to run an older Rev with pre6. Although I forgot which one.
 >> It would be cool if there was some way to tell an exact Rev from binary
 >> modules.

 Ben> strings /lib/modules/.../ohci1394.o | grep Rev
That tells me revision of ohci1394, not the whole thing. It's not really
that important. I have a revision that seems to work fine here (with
2.4.21-pre5-ac3), and all other after that freeze the box when I use a
digital camera. I wish I wrote down which revision it was.

Unfortunately this always happens in X so I got no oops.  It can be
unrelated to firewire, since I am forced to use nvidia drivers. FYI the
hang I reported happens even in single user mode without X, the kernel
is not tainted.

                                                Thanks, Petr




