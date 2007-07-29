Message-ID: <46AD0FCD.3040700@s5r6.in-berlin.de>
Date: Mon, 30 Jul 2007 00:08:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-sbp2 login troubles (was Re: linux1394-2.6.git maintenance
	note)
References: <46ACE527.1060408@s5r6.in-berlin.de> <20070729202532.GA8001@EIS>
	<46AD06A0.9050906@s5r6.in-berlin.de> <20070729215158.GA9479@EIS>
In-Reply-To: <20070729215158.GA9479@EIS>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Cc: linux1394-devel@lists.sourceforge.net

Andreas Klauer wrote:
> On Sun, Jul 29, 2007 at 11:29:04PM +0200, Stefan Richter wrote:
>> is your dual LU device a 1394b device?
> 
> No, it's very old already,

Hmm, I wondered if it was because on plain 2.6.22, gap count
optimization is disabled for a setup of an 1394a node + an 1394b node,
while with my patchkit and with 2.6.23-rc1, gap count optimization is
activated for that setup.  So that post 2.6.22 change is not relevant to
your setup.
-- 
Stefan Richter
-=====-=-=== -=== ===-=
http://arcgraph.de/sr/



