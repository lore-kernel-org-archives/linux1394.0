Date: Sun, 13 Jul 2008 15:23:17 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: conditional list moderation
Message-ID: <tkrat.6b0f7470cbeebf0f@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

For everybody's information:

linux1394-devel and -user have generally been unmoderated and open for
postings from non-subscribers, and they will be kept that way.

But in order to cut down on spam on the list, I added the following
regular expressions to sf.net's mailman configuration during the past
few months.  They cause messages with matching headers to be held up
for moderation:

URIBL_
RCVD_IN_SORBS_
RCVD_IN_DSBL
RCVD_IN_NJABL
HELO_DYNAMIC_
MIME_BOUND_NEXTPART
MIME_HEADER_CTYPE_ONLY
MIME_BASE64_BLANKS
MIME_BASE64_TEXT
FORGED_MUA_
HTML_MIME_NO_HTML_TAG
HTML_COMMENT_SAVED_URL
HTML_FONT_BIG
HTML_FONT_FACE_CAPS
HTML_TITLE_EMPTY
HTML_NONELEMENT
HTML_IMAGE_RATIO
PLING_PLING
INVALID_MSGID
RATWARE_HASH
UNDISC_RECIPS
FORGED_YAHOO_RCVD
FORGED_HOTMAIL_RCVD
FORGED_AOL_TAGS
BODY_ENHANCEMENT
URG_BIZ
US_DOLLARS_
MILLION_USD
NA_DOLLARS
DIET_
RISK_FREE
PRIORITY_NO_NAME
FROM_NO_LOWER
SUBJ_ALL_CAPS
MISSING_SUBJECT
DEAR_FRIEND
DEAR_SOMETHING
FROM_HAS_ULINE_NUMS
FROM_HAS_MIXED_NUMS
YOU_WON
NIGERIAN_BODY
TRACKER_ID
Subject.*GB2312
Subject.*gb2312
Subject.*koi8
BLANK_LINES_
HTML_MESSAGE

Note that especially HTML_MESSAGE sometimes causes legitimate postings
to be flagged for moderation.  But I observed occasional spam which had
no other useful headers to match, hence I kept it for now.

Also, postings with a body size bigger than 100 kB (linux1394-devel) or
50 kB (-user) are being held up for moderation.

There is currently just one list moderator and administrator, and that's
me.  I think there should be a second person on stand-by for list
administration in the long term.  This person would have to be subscribed
to the lists for years to come, keep the admin passwords somewhere safe,
and take over administrative tasks (notably start monitoring mails from
linux1394-devel-owner and -user-owner and moderate) in case that I am
going to be away for long, announced or unannounced.  Any takers?
-- 
Stefan Richter
-=====-==--- -=== -==-=
http://arcgraph.de/sr/





