In-Reply-To: <200708301413.l7UEDGfR031876@cichlid.com>
References: <200708301413.l7UEDGfR031876@cichlid.com>
Mime-Version: 1.0 (Apple Message framework v752.3)
Message-Id: <1083B2E0-38A1-4319-982D-07832A14688D@dennedy.org>
From: Dan Dennedy <dan@dennedy.org>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Date: Thu, 30 Aug 2007 18:39:59 -0700
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 30, 2007, at 7:13 AM, Andrew Burgess wrote:

>> Also, as an update, I have OHCI 1.1 hardware now in my main dev
>> system, and I did get juju to stream, but with intermittent success.
>
> Would you say more about what happened?
>
> Were you using just libraw1394 or other 1394 libs too? I was having
> malloc corruption problems with libiec61883
>

This is on firewire (not ieee1394) on i386 SMP (dual Athlon) using  
juju branch of libraw1394. I was streaming using libiec61883 - no  
malloc corruption. The intermittent behaviour was that sometimes I  
received DV, other times not.




