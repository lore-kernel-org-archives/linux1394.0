Message-ID: <41C04B80.2090203@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: A solution for bus resets
References: <20041213.082657.112626482.ppercot@free.fr>
In-Reply-To: <20041213.082657.112626482.ppercot@free.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 15 06:41:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Patrick Percot <ppercot@free.fr>

Patrick Percot wrote:
> I found  a solution to  the problem I  described in the  thread "Problem
> loading SCSI Host (kernel 2.6.9)".

[Rehash of the problem: Some devices do not respond properly to config 
ROM queries shortly after bus resets. In particular, this has been 
observed with those bus resets which are generated to change the root 
node to a CMC node, i.e. reorder node IDs.]

> I have added a timer after resets,

[...in ohci1394...]

 > and this solution works for me (there
> is  no  need  to  remove  the   "else"  part  of  code  at  the  end  of
> nodemgr_do_irm_duties function. 
> 
> As  I think  that this  kind  of problems  can possibly  occur in  other
> circumstances, I have added this timer in ohci_devctl function. It makes
> the solution more global.

Patrick, I think I speak for others here, especially us SBP-2 users, 
when I say that your contribution is very much welcome.

Alas I did not yet manage to review the code in question. Furthermore, 
my own hardware seems to be unaffected by the problem at hand. But here 
is my first uninformed opinion anyway:

I believe we have to fix (or optimize) the *nodemgr*. And we should do 
this specifically and only in the nodemgr code (i.e. at the application 
layer and bus management layer, spoken in terms of the IEEE 1394 
architecture). What we seem to have to do is to re-evaluate how and when 
nodemgr performs which function and how well this works with real 
Firewire products you can buy.

I have yet to check how the function in ohci1394, which Patrick proposes 
to modify, relates to the app & mgmt layers of Linux' 1394 stack. The 
ohci1394 code should only contain the glue between transaction layer and 
link layer, shouldn't it? Therefore it should *not* contain code related 
to timing of the app & mgmt layers.

Patrick, you are principally right when you ar saying that this problem 
and related problems potentially occur at other occasions too. Of which 
come to my mind:
  - nodemgr's config ROM queries after other bus resets, e.g. resets that
    were caused by user-space programs through raw1394 or triggered by
    other nodes --> Should be feasible to address in nodemgr.c.
  - config ROM queries by other app layer drivers; which ones do this?
    I know sbp2 does. Are config ROM queries of sbp2 always a consequence
    of nodemgr's config ROM queries? If yes, a proper timing in nodemgr
    means a proper timing in sbp2.
  - config ROM queries by user-space programs (e.g. a video application
    that search for AV/C devices) --> Address this in the application
    program.
  - other protocol-level access by app layer drivers and user-space,
    e.g. SBP-2 reconnection attempts by sbp2 ---> Address this in the
    respective driver or program.
But again, this is just my present opinion, a more thorough review pending.

[And another remark to nodemgr: As I mentioned at another occasion, some 
small related fixes have to be done to nodemgr anyway. For example, 
nodemgr needs to check for the presence of a BM properly before 
performing bus mgmt functions in the IRM code. The IRM "state machine" 
as given in IEEE 1394 is not yet implemented properly.]
-- 
Stefan Richter
-=====-=-=-- ==-- -====
http://arcgraph.de/sr/



