Subject: Re: A solution for bus resets
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41CC492C.8070300@s5r6.in-berlin.de>
References: <20041213.082657.112626482.ppercot@free.fr>
	 <1103902547.3839.16.camel@kino.dennedy.org>
	 <41CC492C.8070300@s5r6.in-berlin.de>
Message-Id: <1103907263.5033.5.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 09:04:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-12-24 at 17:51 +0100, Stefan Richter wrote:
> [device scanning after bus resets]
> Let me bore you again with my concern that fixes/workarounds should 
> remain specific and address the problem at hand, which I believe is to 
> improve robustness of _nodemgr_'s timing.

I agree; notice I have not yet committed it. I put this in my working
copy using the said replacement function call to try it out, and I have
been waiting to hear from others. If I read many things like "this works
for me too; thank you!" then I am inclined to commit it as interim
workaround to relieve some pain :-)
 





