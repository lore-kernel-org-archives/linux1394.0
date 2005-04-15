Message-ID: <425F72AD.2090003@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: 1394 hang on SiS chipset
References: <4257C68E.7010908@informatik.uni-bremen.de> <425EEB01.7050409@s5r6.in-berlin.de>
In-Reply-To: <425EEB01.7050409@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 15 00:54:08 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>> "Running dma failed because Node ID is not valid"
> 
> 
> I don't remember something like this being discussed before. Would it be 
> possible + helpful to ignore the invalid value (as a local hack on the 
> affected machine)?

Just ignoring this error does not work. Meanwhile I added some debug 
messages to the firmware of the connected device and see that there are 
constantly ISO cycle timeout interrupts generated. I guess there is a 
bug in the SiS chipset and there is nothing we can do about :-(

Thanks,

  Arne



