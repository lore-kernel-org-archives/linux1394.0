Subject: Re: How to dump AV/C commands??
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
References: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
Message-Id: <1059838567.6717.482.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  2 08:38:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kohei Ogura <koh39@sfc.wide.ad.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2003-08-01 at 17:19, Kohei Ogura wrote:

> I'm using an Analog DV-converter which can recieve analog TV stream and 
> convert it to DV stream. This device has an Windows application which 
> can control the channel of the tuner and other stuffs. I'm trying to 
> dump the command send by Windows with Linux by making fcp_handler and 
> wait the command with loop_iterate. But the iterate doesn't even 
> response.

You might find the device simply complies with the AV/C Tuner command
set:
http://www.1394ta.com/Technology/Specifications/specifications.htm
What does the config ROM on the device look like? There is a program in
libavc1394 that will generate a report of the ROM contents. 







