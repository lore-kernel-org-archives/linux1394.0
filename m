Subject: Re: Do I have an IRM problem?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3EA439A0.1070507@keyww.com>
References: <3E9F93C9.1060005@keyww.com>
	 <1050675534.16701.23.camel@localhost>  <3EA439A0.1070507@keyww.com>
Message-Id: <1050952700.12520.22.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 21 12:20:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-04-21 at 14:34, Travis Griggs wrote:
> So, for the naive, how exactly is this done? This is something I pass 
> during a module load? I just list the 3 1394 modules in /etc/modules and 
> let the system do the rest. Is this something I can do in there? Or is 
> this a compilation thing?

for Debian, you can add the module parameter to ohci1394 in
/etc/modules:
ohci1394 attempt_root=1

> Using gscanbus, I am seeing as you say. I assume the "top" node is the 
> root node;

Correct.

> it's not always the node of the box running gscanbus though.

It does not have to be the Linux box; it has to a cycle master capable
node. The Linux box is for sure, but my DV camera is as well, and my
iBots are not.






