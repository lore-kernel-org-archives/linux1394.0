Subject: Re: CSR1212 Image generation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1057604287.6045.8402.camel@stevek>
References: <200306301023.58702.fgretief@sun.ac.za>
	<200307031050.45572.fgretief@sun.ac.za>
	<1057282959.26642.8254.camel@stevek> 
	<200307071021.14323.fgretief@sun.ac.za>  <1057604287.6045.8402.camel@stevek>
Message-Id: <1057801256.9714.8802.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 18:42:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>
Cc: Francois Retief <fgretief@sun.ac.za>

Yet another Config ROM image generator code has been committed to SVN. 
It is basically the code that Francois Retief posted with modifications.

Some of the modifications to Francois's code is that allocation of
additional cache regions for Extended ROMs is done at the top level of
image generation.  This keeps the csr structure out of most of the image
generation code.  Also, if an Extended ROM is needed, the code will try
to estimate the number of additional regions that will be needed.  This
is similar to the total space prediction that was in one of Francois's
early image generators; the biggest difference being that the current
version handles the case when the estimate is incorrect.  This was done
to reduce the penalty incurred when adding multiple Extended ROMs as
that would change the layout of all leaves and directories below the
root directory.

This should generate correct Config ROM images (I hope).  I have been
testing it with hacked up 1394 core code and it appears to work for me. 
I'll try to clean up my changes to the 1394 code and commit it to the
config-rom-2.4 branch later this week or next week.  (Note that this is
only for Config ROM image generation, I have not yet tried the parsing
yet.)

Enjoy,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




