Message-ID: <421D1BB5.1000901@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
MIME-Version: 1.0
Subject: Re: [patch 2/2] sbp2: fix hang on unload
References: <200502230958.j1N9wcMA020943@shell0.pdx.osdl.net> <20050223220134.GR1111@conscoop.ottawa.on.ca> <20050223145646.460c15c3.akpm@osdl.org> <20050223233607.GU1111@conscoop.ottawa.on.ca>
In-Reply-To: <20050223233607.GU1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 23 16:12:25 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Andrew Morton <akpm@osdl.org>, hugang@soulinfo.com, linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Wed, Feb 23, 2005 at 02:56:46PM -0800, Andrew Morton wrote:
>>>>From: Hu Gang <hugang@soulinfo.com>
>>>>
>>>>This is an untested fix for sbp2 based on Parag Warudkar's recently-merged
>>>>fix for raw1394.
> 
> I don't want to accept this patch without either someone who can
> reproduce the problem or an explanation of why it's a problem.  I spent

I agree; to me it appeared a shot-in-the-dark hope for a fix, which it 
is not.

> would matter.  I also don't experience any hangs when removing sbp2, and

rmmod sbp2 hangs for me, at least when some scsi modules (sr, sg) had 
been loaded as well. I am out of town this week to be able to test the 
case with no sbp2 devices attached or scsi modules loaded.

> couldn't even reproduce Parag's raw1394 bug.  Accepting a fix for
> something that may not even be a problem seems unwise.

I also reproduce the raw1394 hang, and the patch is applied to my 
working copy, and it did fix it. svn was down late last week, so I was 
unable to commit it. I see now Jody has commit access, which is cool.



