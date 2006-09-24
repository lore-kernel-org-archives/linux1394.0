Message-ID: <4516EA01.40902@s5r6.in-berlin.de>
Date: Sun, 24 Sep 2006 22:26:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 scsi abort and reset of non responding devices
References: <BAY120-F40C5EF641435AA33301E03B0270@phx.gbl>
In-Reply-To: <BAY120-F40C5EF641435AA33301E03B0270@phx.gbl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Will ." <nodenet@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Will wrote:
...
> In the 
> end I decided to try a write to RESET_START and call the highlevel host 
> reset which does seem to get things going again.

Do you mean hpsb_reset_bus or sbp2_host_reset or something else?

> I've modified the abort function as well as the sbp2 draft indicated some 
> additional requirements.

Well, the spec offers several ways to abort tasks.

> I've attempted to update the command orb  RQ_FMT to 
> 3 as recomended in the section about aborting commands. I'm not sure I'm 
> calling the PCI functions correctly. I also send a task management orb with 
> the function set to ABORT_TASK_REQUEST and the ORB offset set to the 
> relevant command orb address. Under my current testing enviornment it 
> returns a  status code of 9 (function rejected). I believe that this could 
> be because the target does not implement this function,

Or because you kept sbp2_agent_reset in there? (/If/ you did, that is...)

> of course there 
> could be any number of other reasons (I'm not 100% sure I'm setting the ORB 
> offset correctly for starters).

There are issues with sbp2's ORB handling anyway. (That's what I wanted
to work on in September but once again there were too many distractions.)

> My source is a little messy but I've tried to clean it up a bit and get rid 
> of any c++ style comments I may have inadvertantly used :)  and put 
> debugging code in the appropriate conditional sections etc. I'm quite happy 
> to send a patch or the modified source files if it would be of any use let 
> me know.

It would be nice if you would post a diff. This would answer my topmost
question, and certainly more. Canonical patch format or style are not
necessary at all unless you had something to be urgently merged.

It's also valuable to hear about modifications which did not end in
improvements. Thanks a lot,
-- 
Stefan Richter
-=====-=-==- =--= ==---
http://arcgraph.de/sr/



