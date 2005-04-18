Message-ID: <426412D3.6060507@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: 1394 hang on SiS chipset
References: <4257C68E.7010908@informatik.uni-bremen.de> <426237C9.7030900@s5r6.in-berlin.de> <42636F31.6030000@informatik.uni-bremen.de> <4263EFC7.8000603@s5r6.in-berlin.de> <D175EAAB-3177-47A9-9CEE-A57C37B1E5F4@mac.com>
In-Reply-To: <D175EAAB-3177-47A9-9CEE-A57C37B1E5F4@mac.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 18 13:05:38 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Niels <noggin@mac.com>
Cc: Linux 1394 Development <linux1394-devel@lists.sourceforge.net>

Niels wrote:
> I'm all for that idea! *grin*

I do not know how good the mac mini is tested. You wouldn't guarrante 
that there could not be similar issues, would you? ;-)


> 
> Arne - did you try clearing the computer's contender bit and then  cause 
> a bus reset? I don't know how you'd do that on linux.. but if  you're 
> missing cycle start packets, perhaps making the device cycle  master 
> would help...

I did not try that. I would guess that the chip is just in a messed up 
state - god knows how to get it out from there :-/

I see no point in making a video capture device cycle master capable to 
work around a hardware bug of some ignorant vendor ( no, SiS does not 
answer support requests :-/ ). Lets see it positive: I guess that way 
some student may earn some bucks by soldering parallel port plugs to 
power switches :-D

  /Arne



