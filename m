Message-ID: <20030716081638.25698.qmail@webmail10.rediffmail.com>
MIME-Version: 1.0
From: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Reply-To: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Subject: MCAP and iso contexts
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 01:36:24 2003
Content-type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Another issue that we ran into while implementing the MCAP part 
is:
Per MCAP, we have to allocate a separate channel for every mcast 
addr (apart
 from 224.0.0.1 & 224.0.0.2). This would mean allocating a 
separate iso rx
context. The OHCI cards that we have support 4 iso rx contexts. 
Apart from
the one being allocated for the default broadcast channel we could 
allocate
only 3 more. So the traffic for the 4th different mcast-addr 
onwards
would've to be transmitted on the default bc channel.

We tried the option of multi-channel receive mode, so that we 
allocate only
one context and receive the traffic for the different channels on 
that
context. Since the multi-channel rx mode requires that the DMA 
buffer
operate in buffer-fill mode, the eth1394 driver was not receiving 
the pkts
unless the buffer was getting full.

So if you have mcast apps which exchange small pkts or if you have 
setup the
default bc also to be received as part of the multi-channel 
context, then it
becomes a problem. ARPs wont be received until the buffer fills 
up.

1) Is there anything that can be done by the eth1394 driver so 
that while
using multi-channel receive mode, the driver can receive the pkt 
as soon as
it arrives ? [even though it may not have filled the buffer]

2) If the answer to #1 is no, then the limitation would be: the # 
of
different channels that the driver can support for MCAP will be 
limited by
the card. Traffic for all remaining mcast-groups will be 
transmitted over
the default broadcast channel.

3) Or is there any other way of dealing with this ?

Regards
Ramanathan.R
___________________________________________________
Click below to experience Sooraj R Barjatya's latest offering
'Main Prem Ki Diwani Hoon' starring Hrithik, Abhishek
  & Kareena http://www.mpkdh.com




