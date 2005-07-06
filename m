From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Isoch data length in header
Message-ID: <14669C437B5AFC80D319380C@[10.0.0.14]>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 09:53:21 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Does the length in the isoch header include the header and 2 CRC quadlets? 
I've been assuming it doesn't and only includes the payload. (I'm trying to 
interpret packet dumps and it's not clear where the packet ends.)



