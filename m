Subject: Re: Do I have an IRM problem?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1050675534.16701.23.camel@localhost>
References: <3E9F93C9.1060005@keyww.com> 
	<1050675534.16701.23.camel@localhost>
Message-Id: <1050683588.589.2463.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 09:34:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-04-18 at 07:18, Dan Dennedy wrote:
> 
> Steve Kinnenberg just sent a patch to the list that affects this under
> the "2.5.67-mm3: Bad: scheduling while atomic" thread. However, I
> believe it affects trunk/kernel 2.5.x only.

The patch that I posted the other day was just a quick test hack.  While
that patch should work on the 2.4 branch as well, it will not fix
Travis's problem.  I plan to be working on a cleaner version of that
patch today.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




