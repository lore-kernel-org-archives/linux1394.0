Message-Id: <6C45CB2833D9604A935EC3F570D3D9D3F9BA3F@cp-its-exs01.mail.saic.com>
From: "Gothard, Benny M." <BENNY.M.GOTHARD@saic.com>
Subject: Re: linux1394-Plug & Play
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 23 15:12:00 2004
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

We have an application where we want the plug and play when a new device is
added to 1394 chain to 
"not renegotiate" priorities and bus until we issue a sw command to allow
this to occur. The same would be true if an existing connection got broken.
This is because we want the isochronous data to continue until we get to a
good time in the real-time event and data processing to occur such that the
vehicle we are controlling can continue mobility or other real-time control
and if possible get to safe physical speeds / motions states before the 1394
renegotiation occurs.

Your comments will be appreciated.




thanks  benny m gothard
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
PLAN: !! good relationships--JESUS & LORD, Family, others, & "then the job"
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
Benny M Gothard     720 981 2418 fax7488    (secretary 2407  fax9270 )
Senior Ground Vehicle Vetronics Engr.         benny.m.gothard@saic.com
(default reply)
SAIC- FCS- MGV-CoreVetronics		      (bgothard@cis.saic.com)
(alternate)
8100 Shaffer Parkway #100
Littleton Co 80127				mobile cell 303 503 6959
+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
<http://www.saic.com/> 
  (C:\Documents and Settings\bgothard.CIRUS\Application
Data\Microsoft\Signatures/BMGemailSignature.rtf)




