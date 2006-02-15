In-Reply-To: <2226.1139990146@www024.gmx.net>
References: <CBB7C396-F7A4-4E9E-B29D-037CAB4A7AD4@key.net> <2226.1139990146@www024.gmx.net>
Mime-Version: 1.0 (Apple Message framework v746.2)
Message-Id: <F4E190AB-21C8-4181-9609-A421B8607A54@key.net>
From: Travis Griggs <TGriggs@key.net>
Subject: Re: raw1394_iso_recv_flush()
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 15 15:32:00 2006
Content-Type: text/plain;
	format="flowed";
	charset="US-ASCII";
	delsp="yes"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 14, 2006, at 23:55, Alexander Neundorf wrote:

> Hi,
>
>> Von: Travis Griggs <TGriggs@key.net>
>>
>> Couple of questions:
>>
>> 1) Has anyone used epoll with a 1394 fd?
>
> I don't know.
>
>> 2) When is the correct time to call raw1394_iso_recv_flush()? Before
>> or after a poll/select/epoll?
>
> I use it for receiving single images over the iso channel. If I didn't
> get all packets I call recv_flush() after a timeout at the end of the
> image.
> But I'm still using 2.6.5 here.

The problem with this is that you have to do a timeout. I want to be  
as quick as possible. I've gotten around this in the past by setting  
an irq of 1. So that I should get pinged every packet. But I've  
wondered lately whether this ALWAYS works and I've learned from hard  
experience don't always work so well when you run at these high irq  
rates.


--
Travis Griggs
Objologist
10 2 letter words: "If it is to be, it is up to me"



-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions
described at
http://www.key.net/disclaimer.htm




