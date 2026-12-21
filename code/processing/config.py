# MNE-BIDS-Pipeline-style settings for doi_10_25430_researchdata_cab_unipd_it_00001405 (generated during BIDS-NIRS conversion; edit for your analysis).
# Run: python code/processing/fnirs_pipeline.py --config code/processing/config.py

bids_root = '../..'                 # this deposit's root, relative to this file
deriv_root = None                   # default: <bids_root>/derivatives/fnirs-pipeline
subjects = 'all'
sessions = 'all'
task = 'pWMAd'
runs = 'all'
conditions = ['100', '10', '110', '210', '30', '130', '230', '20', '120', '220', '12', '112', '212', '32', '132', '232', '22', '122', '222', '11', '111', '211', '31', '131', '231', '21', '121', '221', '36', '136', '236', '27', '127', '227', '116', '216', '37', '137', '237', '16']   # trial_type values in events.tsv
task_is_rest = False
epochs_tmin = -5.0
epochs_tmax = 15.0
baseline = (None, 0)
l_freq = 0.01
h_freq = 0.5
sci_threshold = 0.5                 # scalp-coupling index; only applied to raw intensity / OD data
tddr = True
ppf = 6.0
short_channel_regression = True   # needs mne-nirs; short channels found by code/qc
reject = None
hb_already = False                 # True: the files hold HbO/HbR already (OD / Beer-Lambert steps skipped)
n_jobs = 1
