From: Bing Bai <bbai@sipi.usc.edu>
Subject: write to firewire HD directly?
In-Reply-To: <20050226164836.C098B88AEC@sc8-sf-spam1.sourceforge.net>
Message-ID: <Pine.GSO.4.60.0502260911080.25516@biron.usc.edu>
References: <20050226164836.C098B88AEC@sc8-sf-spam1.sourceforge.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 26 09:41:57 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

We have a sensor communicating with PC through 1394 in isochronous mode. 
Is it possible to attach an external 1394HD to the same bus and record 
the data from sensor to HD directly?
Can I do the following?
1. Open a file on the 1394 disk
2. Tell the sensor to start sending data, and the data goes to the 1394 
disk directly
3. Tell the sensor to stop after a given time
4. Close the file on 1394 disk

I searched this mailing list but could not find the answer. Can someone 
give me a hint?

Thanks,
Bing



