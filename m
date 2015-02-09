Message-ID: <54D8B189.80309@gmail.com>
Date: Mon, 09 Feb 2015 08:09:29 -0500
From: nick <xerofoify@gmail.com>
MIME-Version: 1.0
Subject: Re: [PATCH] media:firewire:Remove unneeded function definition,
	avc_tuner_host2ca in firedtv-avc.c
References: <1423423437-31949-1-git-send-email-xerofoify@gmail.com>	<20150209005500.104d20a6@kant>	<54D80CCC.5030700@gmail.com>
	<20150209074302.79876412@kant>
In-Reply-To: <20150209074302.79876412@kant>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux-media@vger.kernel.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, mchehab@osg.samsung.com



On 2015-02-09 01:43 AM, Stefan Richter wrote:
> On Feb 08 nick wrote:
>> On 2015-02-08 06:55 PM, Stefan Richter wrote:
>>> I still am missing research on the question whether or not the Common
>>> Interface serving part of the driver needs to send Host2CA commands.  If
>>> yes, we implement it and use the function.  If not, we remove the
>>> function.  As long as we are not sure, I prefer to leave the #if-0'd code
>>> where it is.  It documents how the command is formed, and we don't have
>>> any other documentation (except perhaps the git history).
> [...]
>> Stefan,
>> I looked in the history with git log -p 154907957f939 and all I got 
>> for this function was 
>>  Wed Feb 11 21:21:04 CET 2009
>>     firedtv: avc: header file cleanup
>>     
>>         Remove unused constants and declarations.
>>         Move privately used constants into .c files.
> 
> The function was added a few commits before this one, by "firesat: update
> isochronous interface, add CI support".
> 
>> Clearly this states to remove unused declarations and avc_tuner_host2ca is unused.
>> Can you explain to me then why it's still needed to be around if there no callers
>> of it?
> 
> See above; in this instance
> 
> 	#if 0
> 	dead code
> 	#endif
> 
> stands in for
> 
> 	/*
> 	 * pseudo code
> 	 */
> 
Then perhaps we need to add callers of this function as it's indeed needed.
Nick



