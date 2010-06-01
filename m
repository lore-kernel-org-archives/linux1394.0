From: "H.S." <hs.samix@gmail.com>
Subject: Re: [PATCH] firewire: core: check for 1394a compliant IRM,
	fix inaccessibility of Sony camcorder
Date: Tue, 01 Jun 2010 00:39:13 -0400
Message-ID: <hu22tj$ne4$1@dough.gmane.org>
References: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>	<4C017477.8000008@s5r6.in-berlin.de>	<4C0284E7.3050803@s5r6.in-berlin.de>	<tkrat.740b506673ccbf6d@s5r6.in-berlin.de>	<htu993$60f$1@dough.gmane.org>	<4C02B483.9080802@s5r6.in-berlin.de>	<htuebt$l80$1@dough.gmane.org>
	<hu0jnr$10b$1@dough.gmane.org>
Mime-Version: 1.0
In-Reply-To: <hu0jnr$10b$1@dough.gmane.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

H.S. wrote:
> 
> So, what is verdict?

Should have been "So, what is the verdict?"

Anyway, just wanted to give a little additional information, in case
this is significant. While testing the camcorder on a different Debian
machine running Unstable and 2.6.32-5-686-bigmem kernel, I did not face
the face problem I reported earlier. On this new machine, I was able to
connect the camera and grab a footage using dvgrab. The syslog had this
in it:
May 30 19:31:42 blue kernel: [ 5203.926694] firewire_core: skipped bus
generations, destroying all nodes
May 30 19:31:42 blue kernel: [ 5204.424019] firewire_core: rediscovered
device fw0
May 30 19:31:42 blue kernel: [ 5204.516343] firewire_core: created
device fw1: GUID 08004601024aca36, S100
May 30 19:31:42 blue kernel: [ 5204.516346] firewire_core: phy config:
card 0, new root=ffc1, gap_count=5
May 30 19:31:42 blue kernel: [ 5204.525209] firewire_core: skipped bus
generations, destroying all nodes
May 30 19:31:43 blue kernel: [ 5205.024019] firewire_core: rediscovered
device fw0
May 30 19:31:43 blue kernel: [ 5205.116912] firewire_core: rediscovered
device fw1


-- 

Please reply to this list only. I read this list on its corresponding
newsgroup on gmane.org. Replies sent to my email address are just
filtered to a folder in my mailbox and get periodically deleted without
ever having been read.




