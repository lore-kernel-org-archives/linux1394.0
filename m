Message-ID: <42CC1E97.4030208@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Isoch data length in header
References: <14669C437B5AFC80D319380C@[10.0.0.14]>
In-Reply-To: <14669C437B5AFC80D319380C@[10.0.0.14]>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 11:11:26 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> Does the length in the isoch header include the header and 2 CRC 
> quadlets? I've been assuming it doesn't and only includes the payload. 

The spec says the header's data_length component specifies the size of 
the "data field". The data_CRC quadlet is not part of the "data field". 
Your assumption is correct.
-- 
Stefan Richter
-=====-=-=-= -=== --==-
http://arcgraph.de/sr/



