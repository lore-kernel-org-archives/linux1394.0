Message-ID: <46AF7E47.1000803@s5r6.in-berlin.de>
Date: Tue, 31 Jul 2007 20:24:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH 4/6] firewire: fw-sbp2: split logical unit data from
	target data
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>	
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>	
	<tkrat.e500fa98795b04c4@s5r6.in-berlin.de>	
	<tkrat.82323335e79ef020@s5r6.in-berlin.de>	
	<tkrat.4a384a827862d721@s5r6.in-berlin.de>
	<59ad55d30707311020w4dc02537m342623facd15e64b@mail.gmail.com>
In-Reply-To: <59ad55d30707311020w4dc02537m342623facd15e64b@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> I'd like to keep comments wrapped just below the 80 columns
> mark.  Emacs puts a '\' in the last column and wraps the line for
> lines that are 80 columns and over,

Well, that's stupid of emacs, but I can leave the comment alone.

(Actually I find myself expanding source editor windows to the full
height of the screen all the time, while I've still got some unused
space sideways even with another editor and a terminal open.  So a
column limit bigger than 80 would better fit my own needs.)

>>  static int sbp2_scsi_slave_configure(struct scsi_device *sdev)
>>  {
>> -       struct sbp2_device *sd = sdev->hostdata;
>> -       struct fw_unit *unit = sd->unit;
>> +       unsigned workarounds =
>> +               ((struct sbp2_logical_unit *)sdev->hostdata)->tgt->workarounds;
> 
> I think it's clearer to just assign sdev->hostdata to a local struct
> sbp2_logical_unit pointer.  This avoids the big ugly cast and breaks
> an otherwise long line into a couple of more easily digestable
> assignments.  Or just use lu->tgt->workarounds in the code.

OK.
-- 
Stefan Richter
-=====-=-=== -=== =====
http://arcgraph.de/sr/



