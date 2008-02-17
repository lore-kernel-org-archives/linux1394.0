Message-ID: <47B8AC27.7000600@joow.be>
Date: Sun, 17 Feb 2008 22:50:31 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: iso transmit reliability
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dear list,

Can anyone tell me to what extent ISO transmission is tested/used in the 
old stack?

I'm seeing a lot of weirdness once packet sizes get larger than 1k. I'm 
trying to figure out why this is, but I can't grasp it yet. I'm starting 
to wonder whether the memory barrier approach used still holds when pci 
bridges start to play a role...

Thanks,

Pieter



