Message-ID: <3EA439A0.1070507@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Do I have an IRM problem?
References: <3E9F93C9.1060005@keyww.com> <1050675534.16701.23.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 21 11:35:08 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> This sounds very much like an IRM problem. The root node must be cycle
> master. gscanbus is very nice at showing topology, issuing resets, and
> seeing the topology change.
> 
> I have noticed that at some point last year, ohci1394 was improved in
> how it establishes itself as root during bus reset and the module param
> attempt_root went away. This was working good for me. Recently, I have
> been having problems with my digital camera working automatically
> because quite often a non-cycle master capable node is becoming root. I
> also see the ohci1394 attempt_root module parameter is back. (Or did it
> never leave? Me gets confused keeping track of changes.) Try using
> attempt_root=1.

So, for the naive, how exactly is this done? This is something I pass 
during a module load? I just list the 3 1394 modules in /etc/modules and 
let the system do the rest. Is this something I can do in there? Or is 
this a compilation thing?

Using gscanbus, I am seeing as you say. I assume the "top" node is the 
root node; it's not always the node of the box running gscanbus though.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




