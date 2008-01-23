Message-ID: <4796EDEA.8050109@s5r6.in-berlin.de>
Date: Wed, 23 Jan 2008 08:34:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: giving up on config rom issues
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>	<4792DF1E.1030305@redhat.com>	<47932E89.1010804@s5r6.in-berlin.de>	<47938A35.2060905@redhat.com>
	<4796526F.409@redhat.com> <4796D305.4000405@redhat.com>
In-Reply-To: <4796D305.4000405@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Nope, not yet. Best as I can tell, there's a subtle race condition that I
> haven't yet isolated.

I hope you don't do as the subject says you already did.  :-)

> The times I can't access the drive, I'm getting a bus reset before
> successfully reading the config rom, and all subsequent attempts fail to read
> the config rom fail as well.

The intention was that there will be another ROM reading job scheduled
later on, which will then succeed.  There is probably an error somewhere
in the logic.  I.e. fw_node_event() does a wrong decision, or does the
right decision but falls short to execute it properly...

Besides, some places in the drivers which set and get and device
generation and node ID need to be tightened up.  I started something but
haven't finished it yet.  I don't know whether this is related to the
problem.
Postings: http://lkml.org/lkml/2007/10/31/462
Patches: http://me.in-berlin.de/~s5r6/linux1394/pending/ (the ones from
November 1)
Maybe I should finish this stuff now according to the comment I got on
LKML and repost for you to try?  Or maybe you got more ideas to try yet...
-- 
Stefan Richter
-=====-==--- ---= =-===
http://arcgraph.de/sr/



