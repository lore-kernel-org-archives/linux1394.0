Message-ID: <44991622.2000109@s5r6.in-berlin.de>
Date: Wed, 21 Jun 2006 11:49:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [git pull] ieee1394 tree for 2.6.18
References: <44954102.3090901@s5r6.in-berlin.de>	<Pine.LNX.4.64.0606191902350.5498@g5.osdl.org>	<4497D014.1050704@s5r6.in-berlin.de>	<Pine.LNX.4.64.0606202001520.5498@g5.osdl.org>
	<1150871560.4517.13.camel@grayson>
In-Reply-To: <1150871560.4517.13.camel@grayson>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>
Cc: Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>, Linus Torvalds <torvalds@osdl.org>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

Ben Collins wrote:
> On Tue, 2006-06-20 at 20:07 -0700, Linus Torvalds wrote:
>> Ok, I pulled, and pushed out, but this tree is really problematic: the 
>> authorship info has been dropped entirely, it looks.
> 
> Sorry about that. Was caused by the patches coming in to me in non-git,
> non-mbox form, and me not taking the time to do each one by hand. Wont
> be like that after this.

Yes, I pointed Ben to patch files which lacked original rfc822 headers.
Sorry for causing trouble.

A related question: If a patch written by author A is forwarded via
e-mail by person B to git tree maintainer C, and C imports the mail with
git-am or git-applymbox --- will git catch the _last_ "From: " line
(hopefully listing the address of A) or the first "From: " line (which
contains the forwarding address of B) as author of the patch?

Similarly, will it care for the last or first "Subject: " line? (The
first line being the actual mail header, the last being a line in the
mail body or a line in a plain-text encoded attachment, that is.)

Thanks,
-- 
Stefan Richter
-=====-=-==- -==- =-=-=
http://arcgraph.de/sr/



