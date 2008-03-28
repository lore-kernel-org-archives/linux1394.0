Message-ID: <47ED4169.4000504@s5r6.in-berlin.de>
Date: Fri, 28 Mar 2008 20:05:13 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers
	due to slow SClk init
References: <200803271758.54579.jwilson@redhat.com>
	<200803272342.02708.jwilson@redhat.com>
	<47ECB419.6050108@s5r6.in-berlin.de>
	<200803281015.24557.jwilson@redhat.com>
In-Reply-To: <200803281015.24557.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> On Friday 28 March 2008 05:02:17 am Stefan Richter wrote:
>> The only thing that's not clear to me is whether IntEvent.regAccessFail
>> can be checked immediately after the respective register access.  I
>> would hope so.
> 
> That was my assumption/hope as well. If not, it would seem to be a lot less 
> useful.

I should worry less and read more carefully.  "When a register access 
fails, this bit shall be set before the next register access."

(PS, just thinking out loud:  Before we can use it, we need to enable it 
in IntMask.  We cannot access IntMask nor IntEvent while LPS == 0 
though, according to OHCI 1.0.)
-- 
Stefan Richter
-=====-==--- --== ===--
http://arcgraph.de/sr/



