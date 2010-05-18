Message-ID: <4BF3134E.9000309@s5r6.in-berlin.de>
Date: Wed, 19 May 2010 00:23:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: wait for PHY register accesses to complete
References: <tkrat.04471e923fc70368@s5r6.in-berlin.de>
	<4BC57014.10309@ladisch.de> <4BC57646.1070000@ladisch.de>
	<tkrat.c092905826e2cb4c@s5r6.in-berlin.de>
	<4BC6CE3C.5070207@ladisch.de>
In-Reply-To: <4BC6CE3C.5070207@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 15, Clemens Ladisch wrote:
> Stefan Richter wrote:
>> On 14 Apr, Clemens Ladisch wrote:
>>>> Stefan Richter wrote:
>>>>> Like in the older ohci1394 driver, a timeout of 100 milliseconds is
>>>>> chosen.
>>>>> ...
>>>>> +	for (i = 0; i < 10; i++) {
>>>>> +		val = reg_read(ohci, OHCI1394_PhyControl);
>>>>> +		if (val & OHCI1394_PhyControl_ReadDone)
>>>>> +			return OHCI1394_PhyControl_ReadData(val);
>>>>> +
>>>>> +		msleep(1);
>>>>>  	}
>>>> For very small values of "100".
...
>> It's mindless cut'n'paste from a throwaway patch of
>> mine from January when I fought with ALi M5271.

I'll even this out, one way or another, but apparently not before the
imminent post-2.6.34 mainline merge anymore.

...
>>> As for the PHY write, it should be possible to post the new value to
>>> the PHY fast enough so that it should not be necessary to sleep in most
>>> cases.
>>>
>>> I'm going to do some measurements ...
> 
> Test program attached; IOMEM_ADDR must be set.
> 
> It turns out busy-waiting wasn't that bad an idea, at least when the
> PHY is idle.
...
> On the VIA controller, I wouldn't want to begin sleeping just because
> the first poll failed, a second one would probably succeed.
> 
> Something like this:
> 
> 	for (i = 0; i < 100; i++) {
> 		val = reg_read(ohci, OHCI1394_PhyControl);
> 		if (...)
> 			return ...;
> 
> 		/*
> 		 * Try a few times without waiting.  Sleeping is necessary
> 		 * only when the link/PHY interface is busy.
> 		 */
> 		if (i >= 3)
> 			msleep(1);
> 	}

A micro-optimization, but why not, I guess.  I'll check my set of
controllers when I get back to Linux things.
-- 
Stefan Richter
-=====-==-=- -=-= =--==
http://arcgraph.de/sr/



