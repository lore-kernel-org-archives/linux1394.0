From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021024003606.GO536@phunnypharm.org>
References: <20021023233630.GN536@phunnypharm.org>
	<002301c27af3$9bd319e0$2b416b82@ai.sri.com> 
	<20021024003606.GO536@phunnypharm.org>
Message-Id: <1035421089.13377.55.camel@kino.dennedy.org>
Mime-Version: 1.0
Subject: Re: Cycle master patch
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 18:15:08 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kurt Konolige <konolige@AI.SRI.COM>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-10-23 at 20:36, Ben Collins wrote:
> 
> Thanks, now I just need some feedback from ppl who can test it.
> Especially someone who has a pcilynx card.

It is beginning to become a real problem with a lack of pcilynx
developers and testers. The rawiso work will be held up as well. I have
seen Dan Maas mention a number of times the need for someone with a
pcilynx to help. It never used to be a problem when Andreas Bombe was
active because he was primarily (solely?) a pcilynx user. I would rather
not propose dropping support for it, but for planning purposes, how long
do you think we should wait before saying that it clearly holds back
progress? I would say that if the rawiso API is completely finished,
polished, has user space support and still no pcilynx support, then we
need to re-examine the issue.

I will give a crack at testing this patch on ohci. If it works but we
don't get any pcilynx feedback and you are not comfortable with it in
the trunk, then I propose we add it to the currently ohci-exclusive
rawiso branch.





